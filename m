From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Wed, 10 Jun 2020 20:17:06 +0000
Message-ID: <84633.c642234457@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-642234457
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people tracking this, I've been taking a look at what @immae has done, what emilazy has shared, and my own work to rewrite the module. It's going well, just slowed down during the week by work. I will open a PR this weekend. I've resolved most of the issues immae highlighted above except for the backwards compatibility, although adding a migration script would be possible.

There's a number of design decisions I've made that will be open for discussion on the PR, and some other issues I have thought of in the process of rewriting it.
