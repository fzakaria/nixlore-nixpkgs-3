From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.qiskit: 0.17.0 -> 0.18.2
Date: Sat, 11 Apr 2020 00:40:26 +0000
Message-ID: <84943.c612281644@nixpkgs.nixlore.dev>
In-Reply-To: <84943@nixpkgs.nixlore.dev>
References: <84943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84943#issuecomment-612281644
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: added retworkx from #84945 (figured out how to get it stable), and then force-pushed.
@GrahamcOfBorg build python37Packages.retworkx python38Packages.retworkx
@GrahamcOfBorg build python37Packages.qiskit python38Packages.qiskit-ignis
