From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mycroft: init at 0.9.19 [WIP]
Date: Mon, 19 Mar 2018 19:25:07 +0000
Message-ID: <36248.c374337786@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248#issuecomment-374337786
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the `HOME` variable setting is still bogus, but it works for me anyways. You propably should have a look at it again.

---

I pushed another change of the HOME variable thing in 20a71005ccf67dc4c7b519565e7cb61706630306

Propably not the right solution, though.
