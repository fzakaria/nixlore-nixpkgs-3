From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt does not compile on i686
Date: Thu, 23 Apr 2020 03:40:30 +0000
Message-ID: <85622.c618158417@nixpkgs.nixlore.dev>
In-Reply-To: <85622@nixpkgs.nixlore.dev>
References: <85622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85622#issuecomment-618158417
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that reverting 40000ebb4bc11948b7cb551237ee9d4f3ccbd5ae fixed this issue.
