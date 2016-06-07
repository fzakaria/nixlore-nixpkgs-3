From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agree on common high-level packaging guidelines
Date: Tue, 07 Jun 2016 18:59:59 +0000
Message-ID: <16041.c224380619@nixpkgs.nixlore.dev>
In-Reply-To: <16041@nixpkgs.nixlore.dev>
References: <16041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16041#issuecomment-224380619
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer yes, thanks! I knew there was a major one I was forgetting. I'd definitely want to include a point about how we think about multiple versions.

I personally think the policy on older versions should be "keep them around as long as the latest version of something else needs them". We'll probably need better tooling to discover reverse build-time dependencies of course.
