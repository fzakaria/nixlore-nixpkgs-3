From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.pam: make pam_unix.so required, not sufficient
Date: Fri, 21 Dec 2018 14:31:29 +0000
Message-ID: <52488.c449403033@nixpkgs.nixlore.dev>
In-Reply-To: <52488@nixpkgs.nixlore.dev>
References: <52488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52488#issuecomment-449403033
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master.

Now that `nss-pam-ldapd` was [fixed](https://github.com/NixOS/nixpkgs/commit/679e8fa932c497eca8163dd4275010e9c4a61bc7) in unstable (thanks @Mic92 :heart: ), I gave `nixosTests.ldap` a go, and it also did went through. So I'd say this is good to merge.
