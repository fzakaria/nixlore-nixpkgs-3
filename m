From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Tue, 10 Apr 2018 08:44:52 +0000
Message-ID: <38636.c380022647@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380022647
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke a bunch of stuff.

```
Can't locate Git.pm in @INC (you may need to install the Git module) (@INC contains: /nix/store/2jnfwr4gmqp49bdpxkwbva940f6m8bff-git-2.17.0/lib/perl5/site_perl /nix/store/1c0dmikm575as2jqfi07zydwzfpf5jzy-perl-libwww-perl-6.15/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/1c0dmikm575as2jqfi07zydwzfpf5jzy-perl-libwww-perl-6.15/lib/perl5/site_perl/5.24.3 /nix/store/1c0dmikm575as2jqfi07zydwzfpf5jzy-perl-libwww-perl-6.15/lib/perl5/site_perl /nix/store/64zx746z8006ihsvznvkdvjpkbhfcsjq-perl-URI-1.73/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/64zx746z8006ihsvznvkdvjpkbhfcsjq-perl-URI-1.73/lib/perl5/site_perl/5.24.3 /nix/store/64zx746z8006ihsvznvkdvjpkbhfcsjq-perl-URI-1.73/lib/perl5/site_perl /nix/store/20xahj4zwagnm2bgxl1myxs7v2d7khf6-perl-TermReadKey-2.37/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/20xahj4zwagnm2bgxl1myxs7v2d7khf6-perl-TermReadKey-2.37/lib/perl5/site_perl/5.24.3 /nix/store/20xahj4zwagnm2bgxl1myxs7v2d7khf6-perl-TermReadKey-2.37/lib/perl5/site_perl /nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/lib/perl5/site_perl/5.24.3 /nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/lib/perl5/5.24.3/x86_64-linux-thread-multi /nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/lib/perl5/5.24.3 .) at /nix/store/2jnfwr4gmqp49bdpxkwbva940f6m8bff-git-2.17.0/libexec/git-core/.git-add--interactive-wrapped line 7.
BEGIN failed--compilation aborted at /nix/store/2jnfwr4gmqp49bdpxkwbva940f6m8bff-git-2.17.0/libexec/git-core/.git-add--interactive-wrapped line 7.
```
