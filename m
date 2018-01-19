From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera does not starts
Date: Fri, 19 Jan 2018 17:44:13 +0000
Message-ID: <33479.c359038865@nixpkgs.nixlore.dev>
In-Reply-To: <33479@nixpkgs.nixlore.dev>
References: <33479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33479#issuecomment-359038865
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill today I updated Opera:

opera --version
50.0.2762.45

But when I want to start it it gives this error:

/nix/store/gqffp7scsi5v8qsmlriag58rp26gv0hw-opera-50.0.2762.45/lib/x86_64-linux-gnu/opera/opera: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
/nix/store/gqffp7scsi5v8qsmlriag58rp26gv0hw-opera-50.0.2762.45/lib/x86_64-linux-gnu/opera/opera_crashreporter: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
/nix/store/gqffp7scsi5v8qsmlriag58rp26gv0hw-opera-50.0.2762.45/lib/x86_64-linux-gnu/opera/opera_crashreporter: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
Illegal instruction (core dumped)
