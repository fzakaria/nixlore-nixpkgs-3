From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Tue, 04 Feb 2020 16:06:52 +0000
Message-ID: <78772.c581983173@nixpkgs.nixlore.dev>
In-Reply-To: <78772@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#issuecomment-581983173
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant comments from other threads: https://github.com/NixOS/nixpkgs/pull/78874#pullrequestreview-352646191

https://github.com/NixOS/nixpkgs/pull/78874#issuecomment-581981908

Summary: ``qiskit-aqua`` depends on docplex -> docloud, which is a "smelly" package and unlikely to get approved. I propose limiting scope to just ``qiskit-terra`` (maybe ``qiskit-aer``) FOR NOW, which have fewer dependencies and are likely to get approved faster.
