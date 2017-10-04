From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Wed, 04 Oct 2017 09:31:47 +0000
Message-ID: <29955.c334100925@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334100925
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need to change $out/lib, depending on where libdeja is located.

On 4 Oct 2017 11:28 am, "pasqui23" <notifications@github.com> wrote:

And now I get
/home/pasquale/.nix-profile/bin/deja-dup: error while loading shared
libraries: libdeja.so: cannot open shared object file: No such file or
directory

—
You are receiving this because you were mentioned.
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334100203>, or mute
the thread
<https://github.com/notifications/unsubscribe-auth/AArCY6LsNvd0FskfclMtdvGwQ5rvhy5Rks5so0_WgaJpZM4Ppkw->
.
