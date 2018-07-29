From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: add missing dependency on 'file'
Date: Sun, 29 Jul 2018 19:14:49 +0000
Message-ID: <43985.r141357476@nixpkgs.nixlore.dev>
In-Reply-To: <43985@nixpkgs.nixlore.dev>
References: <43985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43985#pullrequestreview-141357476
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this is a shell script, I think it will be much easier to maintain if you just do ```wrapProgram``` in postInstall with those paths.
