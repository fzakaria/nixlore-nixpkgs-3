From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Sat, 16 Jun 2018 17:41:03 +0000
Message-ID: <33060.c397828234@nixpkgs.nixlore.dev>
In-Reply-To: <33060@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#issuecomment-397828234
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source hasn't changed and I'm specifically using `llvm_39`. This appears to be a fagility between the relationship of `llvm_39` and `llvmPackages`, used here: https://github.com/NixOS/nixpkgs/pull/33060/files#diff-eab8cee5bbb648c553d5b5aba8ec6a10R12

Is there a better way to get access to the clang libs?
