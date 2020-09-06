From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: gcc-6.5.0: 2 advisories
Date: Sun, 06 Sep 2020 10:52:23 +0000
Message-ID: <88296.c687755285@nixpkgs.nixlore.dev>
In-Reply-To: <88296@nixpkgs.nixlore.dev>
References: <88296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88296#issuecomment-687755285
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2018-12886: Not fixed upstream yet. See [PR 85434](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=CVE-2018-12886).
  Note: While PR 85434 states that a fix was landed in r266379 (Git commit: [89d7557](https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=89d7557202d25a393666ac4c0f7dbdab31e452a2)), it seems that the commit has been reverted from the tree.
- CVE-2019-15847: Fixed upsteam at [e99bfdd](https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=e99bfdd2a8db732ea84cf0a6486707e5e821ad7e), released as version [7.5.0](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/ChangeLog;h=51fed5508dcfe9a9749bb10a93e5856bc4e7053f;hb=b2d961e7342b5ba4e57adfa81cb189b738d10901#l907), [8.4.0](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/ChangeLog;h=142499c563c8c8ce12f31379badac6f20c9be2da;hb=8cd3bffead2ed1d1998c190865694f920fbc93ab#l1458), [9.3.0](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/ChangeLog;h=d8e53874e68611d7d4e7fc6cdb36950b1eec1490;hb=4212a6a3e44f870412d9025eeb323fd4f50a61da#l2102) and [10.1.0](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/ChangeLog-2019;h=9f5782fd458f803833a7b91427ea2a3093818524;hb=6e6e3f144a33ae504149dc992453b4f6dea12fdb#l16404). See [PR 91481](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=91481).
