From: "mlieberman85" <mlieberman85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils mount.cifs fails if using kerberos auth
Date: Tue, 06 Feb 2018 00:36:51 +0000
Message-ID: <34638.c363269771@nixpkgs.nixlore.dev>
In-Reply-To: <34638@nixpkgs.nixlore.dev>
References: <34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-363269771
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through the kernel patches. I do have an idea of how to fix it, but request_key had a pretty big refactor between kernel versions and not sure what the best way is to upload the two patches for the above request_key.c and the older version that can be seen here: https://kernel.googlesource.com/pub/scm/linux/kernel/git/stable/linux-stable/+/linux-4.9.y/security/keys/request_key.c#164
