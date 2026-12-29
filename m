From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl: fails to build due to src download being unavailable
Date: Tue, 29 Dec 2026 21:28:49 +0000
Message-ID: <473244.c8200460661@nixpkgs.nixlore.dev>
In-Reply-To: <473244@nixpkgs.nixlore.dev>
References: <473244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473244#issuecomment-8200460661
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting to see curl failures around this more frequently now.  The intel.com and archive.org links are proving either completely broken or unreliable, at best.  Mirroring the file locally works around the issue for now.  But my real question would be, why is this reusing what appears to be a very old x86-64 RPM build of this instead of using the latest upstream source directly at https://github.com/intel/compute-runtime/releases?  Even the Intel home page linked from https://search.nixos.org/packages?channel=unstable&query=intel-ocl#show=intel-ocl links to the aforementioned github repo directly.
