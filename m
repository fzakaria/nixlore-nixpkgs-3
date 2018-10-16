From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa package is broken on nixos 18.09 channel
Date: Tue, 16 Oct 2018 06:47:43 +0000
Message-ID: <48489.c430120625@nixpkgs.nixlore.dev>
In-Reply-To: <48489@nixpkgs.nixlore.dev>
References: <48489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48489#issuecomment-430120625
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix was merged to `staging-18.09` first because it causes a mass rebuild. We typically bundle several mass rebuilding changes and wait for the rebuilds to finish and succeed on `staging-18.09` before we merge them into `release-18.09`. This may take some time, please be patient.
