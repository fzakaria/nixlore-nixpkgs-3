From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No "buildTarget" for buildPhase
Date: Mon, 21 Nov 2022 09:07:32 +0000
Message-ID: <28047.c1321729404@nixpkgs.nixlore.dev>
In-Reply-To: <28047@nixpkgs.nixlore.dev>
References: <28047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28047#issuecomment-1321729404
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, having `buildTargets` would make the interface more consistent and ensure that the targets appear at the tail of the argument list.
