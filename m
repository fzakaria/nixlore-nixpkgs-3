From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-secrets: 4.7.6 -> 4.7.12
Date: Fri, 09 Oct 2026 11:19:44 +0000
Message-ID: <531207.c6079833325@nixpkgs.nixlore.dev>
In-Reply-To: <531207@nixpkgs.nixlore.dev>
References: <531207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531207#issuecomment-6079833325
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009111944.EF95Y3f_pN7Oy_tCbdFPH0lZeHrqRUTskGYUX_-7kNs@z>

Related update: #550436 now refreshes all three Helm secrets plugins to 4.7.9 and packages the getter and post-renderer capabilities that are still absent from master. This PR's version-only update therefore overlaps, but does not replace, that work.

#550436 remains a draft pending human review. If this bot update lands first, #550436 can be rebased to keep the additional plugins; if #550436 lands first, this version-only update will be superseded. No closure is requested before either update lands.

Disclosure: this coordination comment was assisted by omp using OpenAI GPT-6.1-sol (`openai-codex/gpt-6.1-sol`).
