From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Fix_issue_#17914_:_Add_python_bindings_to_neuro?= =?utf-8?q?n_derivation_and_minor=E2=80=A6?=
Date: Wed, 31 Aug 2016 08:15:02 +0000
Message-ID: <17937.c243691665@nixpkgs.nixlore.dev>
In-Reply-To: <17937@nixpkgs.nixlore.dev>
References: <17937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17937#issuecomment-243691665
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  I have seen. It is a transient problem with the openmpi package.

Neuron do not use nor depend on libibverbs. 

I will re-triger the build to see if the problem has been fixed or not
