From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy for outdated packages
Date: Tue, 04 Jun 2019 19:23:46 +0000
Message-ID: <39282.c498808129@nixpkgs.nixlore.dev>
In-Reply-To: <39282@nixpkgs.nixlore.dev>
References: <39282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39282#issuecomment-498808129
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShalokShalom What exactly do you mean by “broken”? I don't see how we could automatically set `meta.broken = true` for not-updated-for-a-long-time packages -- for instance, the last release of perl (which I guess we can agree should not be marked as broken) is ~a year old.
