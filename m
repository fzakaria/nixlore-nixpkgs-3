From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshguard + service: init at 2.0.0
Date: Fri, 10 Mar 2017 13:50:39 +0000
Message-ID: <23697.c285673349@nixpkgs.nixlore.dev>
In-Reply-To: <23697@nixpkgs.nixlore.dev>
References: <23697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23697#issuecomment-285673349
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nice!
I also prefer `sshguard` over `fail2ban` since it doesn't need a full Python stack. It also supports IPv6, unlike f2b.

I've made some comments on your `sshguard` derivation mainly. The service module looks good.
You should also squash your 3 commits into one, please.
