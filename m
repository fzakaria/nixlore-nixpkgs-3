From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: Add overrideAttrs attribute aliasing overridePythonAttrs
Date: Tue, 17 Mar 2020 10:06:45 +0000
Message-ID: <82772.c599984906@nixpkgs.nixlore.dev>
In-Reply-To: <82772@nixpkgs.nixlore.dev>
References: <82772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82772#issuecomment-599984906
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing that `buildPythonPackage` is indeed invoked again. One way to assert this is by adding to `propagatedBuildInputs` and testing it has an affect on `requiredPythonModules`, which serves as input to `python.buildEnv`.
