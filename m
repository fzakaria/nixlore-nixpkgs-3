From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Mon, 29 Jul 2019 17:22:17 +0000
Message-ID: <65397.r267925143@nixpkgs.nixlore.dev>
In-Reply-To: <65397@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#pullrequestreview-267925143
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ @Scriptkiddi thank you for your feedback! I tried to address most of the issues and marked them as resolved. Still working on ~`fetchFromGitHub` and~ structural `settings`.

> Sorry for the high amount of comments, but it's also a huge PR :/

Don't worry, that's expected in order to achieve quality;) Would splitting this PR e.g. into one w/ package and another with NixOS module help?

> I would add an option to add files and folders to the dataDir because that covers pretty much all the other options sympa has

Something like `environment.etc`? Is there other module that has option like this for me to ~copy it~ study?
