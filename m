From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Never put `buildInputs` and `propagatedBuildInputs` on the PATH
Date: Mon, 20 Aug 2018 18:25:49 +0000
Message-ID: <28325.c414415766@nixpkgs.nixlore.dev>
In-Reply-To: <28325@nixpkgs.nixlore.dev>
References: <28325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28325#issuecomment-414415766
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wan't cyclic dependencies, you're out of luck (simple answer). But if you just want build-time acyclic PATH, use `nativeBuildInputs`.
