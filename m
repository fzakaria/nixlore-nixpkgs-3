From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c++: added support of libcxx with clang
Date: Tue, 25 Oct 2016 13:19:25 +0000
Message-ID: <19832.c256031993@nixpkgs.nixlore.dev>
In-Reply-To: <19832@nixpkgs.nixlore.dev>
References: <19832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19832#issuecomment-256031993
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, boost build correctly with libcxxStdenv with no modification and with the default llvmPackages_37. The problem occurs when trying to compile with  llvmPackages_38. See #19834
