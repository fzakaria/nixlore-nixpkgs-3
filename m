From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: optionally use a FHS environment
Date: Sun, 05 Feb 2017 10:04:36 +0000
Message-ID: <21890.c277508640@nixpkgs.nixlore.dev>
In-Reply-To: <21890@nixpkgs.nixlore.dev>
References: <21890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21890#issuecomment-277508640
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly different applications in BOINC can require any additional dependencies. Maybe instead of adding a flag for each one (which doesn't scale) you want to add `extraEnvPackages` or something like that? Just a suggestion, don't mind me if you think that's less convenient.
