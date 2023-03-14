From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrap CUDA without modifying binary
Date: Tue, 14 Mar 2023 09:09:43 +0000
Message-ID: <76512.c1467688351@nixpkgs.nixlore.dev>
In-Reply-To: <76512@nixpkgs.nixlore.dev>
References: <76512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76512#issuecomment-1467688351
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context: switching from patched runpaths to `LD_LIBRARY_PATH`, as suggested in the discourse thread, would be quite involved if feasible. It's "easy" to wrap executables, but CUDA is mostly shared libraries. Further, we now use the redistributable cuda components, cf. https://github.com/NVIDIA/build-system-archive-import-examples/issues/3 and https://github.com/NixOS/nixpkgs/pull/167016

The MKL situation may differ

_P.S. Sorry for the notification noise, I post because this issue was recently referenced in the CUDA Triage gh project_
