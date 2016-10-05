From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: add patch from debian to remove ControlGroup stanza
Date: Wed, 05 Oct 2016 15:26:16 +0000
Message-ID: <19250.c251708306@nixpkgs.nixlore.dev>
In-Reply-To: <19250@nixpkgs.nixlore.dev>
References: <19250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19250#issuecomment-251708306
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:tada: while he's at it, he should probably also merge 
http://pkgs.fedoraproject.org/cgit/rpms/rtkit.git/tree/0001-SECURITY-Pass-uid-of-caller-to-polkit.patch
http://pkgs.fedoraproject.org/cgit/rpms/rtkit.git/tree/rtkit-mq_getattr.patch
and possibly 
https://anonscm.debian.org/cgit/pkg-multimedia/rtkit.git/plain/debian/patches/0005-no-ptrace-cap.patch (i don't understand that one..)

@Mic92  Are you willing to send them?
