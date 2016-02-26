From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Fri, 26 Feb 2016 14:02:18 +0000
Message-ID: <10233.c189289997@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-189289997
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The settings proposed by @davidak really are required for vim, to the point that providing vim without them out of the box borders on misleading. Speaking for myself, I'm always startled when running `vim` and being treated to the authentic vi experience instead. It's like taking a drink thinking you're getting cola but then it turns out to be milk.

If authentic vi is desired, it makes more sense to me to provide a separate package, e.g., using heirloom vi or nvi.
