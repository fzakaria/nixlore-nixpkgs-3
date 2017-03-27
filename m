From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is linuxPackages.perf dependable on non-NixOS hosts?
Date: Mon, 27 Mar 2017 11:06:01 +0000
Message-ID: <24382.c289422221@nixpkgs.nixlore.dev>
In-Reply-To: <24382@nixpkgs.nixlore.dev>
References: <24382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24382#issuecomment-289422221
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg On the one hand that's true, on the other hand I think that most distros distribute a separate version of perf userspace for each supported kernel? (and that it doesn't work unless you use the right one?) Seems like that has been my experience although I don't know how to reconcile that with well-known kernel policies.
