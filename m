From: "stanpapa" <stanpapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.11.2 -> 2.14.1
Date: Tue, 07 Jul 2026 15:45:34 +0000
Message-ID: <537092.c4905643394@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092#issuecomment-4905643394
X-GitHub-Login: stanpapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260707154534.jR5-ILprifJtHZALf3g7RdErAsyg02OxszHLiREZfMc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537092`
Commit: `9d27e2306e78328545924c0a2b4f6f7ae511ada2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- libintPsi4

  :white_check_mark: 2 packages built:

- cp2k
- libint

---

libintPsi4
<pre>generating code for CR_DerivGaussP0InBra_aB_g100__0__g__1___TwoPRep_g010__0__s__1___Ab__up_0 target=&lt; g100(0) g(1) | TwoPRep | g010(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_h__0__g__1___TwoPRep_g010__0__s__1___Ab__up_0 target=&lt; h(0) g(1) | TwoPRep | g010(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_g100__0__l__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; g100(0) l(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_f__0__l__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; f(0) l(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_g100__0__k__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; g100(0) k(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_f__0__k__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; f(0) k(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_g100__0__i__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; g100(0) i(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_f__0__i__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; f(0) i(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_g100__0__h__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; g100(0) h(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_f__0__h__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; f(0) h(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_g100__0__g__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; g100(0) g(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_h__0__g__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; h(0) g(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_f__0__g__1___TwoPRep_g001__0__s__1___Ab__up_0 target=&lt; f(0) g(1) | TwoPRep | g001(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_g100__0__g100__1___TwoPRep_g__0__g__1___Ab__up_0 target=&lt; g100(0) g100(1) | TwoPRep | g(0) g(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP1InBra_aB_m__0__g100__1___TwoPRep_s__0__s__1___Ab__up_0 target=&lt; m(0) g100(1) | TwoPRep | s(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_m100__0__g__1___TwoPRep_s__0__s__1___Ab__up_0 target=&lt; m100(0) g(1) | TwoPRep | s(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InKet_aB_m__0__g__1___TwoPRep_s100__0__s__1___Ab__up_0 target=&lt; m(0) g(1) | TwoPRep | s100(0) s(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP1InKet_aB_m__0__g__1___TwoPRep_s__0__s100__1___Ab__up_0 target=&lt; m(0) g(1) | TwoPRep | s(0) s100(1) &gt; ^ { {0} }
generating code for CR_DerivGaussP0InBra_aB_g100__0__g010__1___TwoPRep_g__0__g__1___Ab__up_0 target=&lt; g100(0) g010(1) | TwoPRep | g(0) g(1) &gt; ^ { {0} }
ninja: build stopped: subcommand failed.</pre>
