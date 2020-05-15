From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.7.0.1 -> 1.7.1
Date: Fri, 15 May 2020 15:13:49 +0000
Message-ID: <87572.c629294669@nixpkgs.nixlore.dev>
In-Reply-To: <87572@nixpkgs.nixlore.dev>
References: <87572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87572#issuecomment-629294669
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `infamousPlugins` has the same error and it might be from the minor bump of lv2 that breaks API: #86985

Exemple fix: https://github.com/openAVproductions/openAV-ArtyFX/commit/6010d1a6034ea684cc2edb22021f034122ccf814
