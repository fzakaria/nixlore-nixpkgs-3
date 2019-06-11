From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_7: skip failing X86 test cases on armv7l
Date: Tue, 11 Jun 2019 21:47:57 +0000
Message-ID: <62894.c501036017@nixpkgs.nixlore.dev>
In-Reply-To: <62894@nixpkgs.nixlore.dev>
References: <62894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62894#issuecomment-501036017
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: why they fail, as far as I could tell it was something about DWARF annotations being generated for the wrong architecture. I don't have a clear understanding of what the test is doing; this is just based on reading the error.
