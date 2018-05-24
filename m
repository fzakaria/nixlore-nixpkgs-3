From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Thu, 24 May 2018 06:51:09 +0000
Message-ID: <39743.c391608288@nixpkgs.nixlore.dev>
In-Reply-To: <39743@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#issuecomment-391608288
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the wrapper script knows about compiler-rt, and both tests pass!
