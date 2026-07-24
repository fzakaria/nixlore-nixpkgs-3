From: "stanpapa" <stanpapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.11.2 -> 2.14.1
Date: Fri, 24 Jul 2026 19:01:19 +0000
Message-ID: <537092.c5073471473@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092#issuecomment-5073471473
X-GitHub-Login: stanpapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260724190119.zabxwt-TH5Pl6ImcSV3Tzmn48xhvX_f8fuv8hqqSbac@z>

I don't think there is a direct way to "fix" it. It's unfortunately, a very time-consuming step without any output. 

One thing we can try would be to use `lld` or `mold` for faster linking.

If timeout is still reached, we could try to increase `max-silent-time` to the time it takes to complete this step.

Do you think any of these options are suitable?
