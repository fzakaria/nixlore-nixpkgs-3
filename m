From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `private` option to `fetchFromGitLab`
Date: Thu, 11 Jul 2019 20:33:36 +0000
Message-ID: <43583.c510643359@nixpkgs.nixlore.dev>
In-Reply-To: <43583@nixpkgs.nixlore.dev>
References: <43583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43583#issuecomment-510643359
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst do you use keys or ssh agent?
do you have this error before or after `phases`? If during some phase, you could find some phase and create that directory manually.
