From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm fails to start the greeter
Date: Sat, 12 Apr 2014 12:16:35 +0000
Message-ID: <2065.c40278941@nixpkgs.nixlore.dev>
In-Reply-To: <2065@nixpkgs.nixlore.dev>
References: <2065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2065#issuecomment-40278941
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also tried:
1. Checking out 7079824
2. Building a VM from there (same expression as above)
3. Running the VM. Logging in as root via lightdm
4. `git checkout release-13.10`
5. Build the VM again
6. Run the VM with the same `qcow2` file
7. Lightdm starts, root login works.
