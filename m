From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: 1.1 -> 1.2
Date: Sat, 26 Dec 2026 12:49:54 +0000
Message-ID: <607618.r6514521892@nixpkgs.nixlore.dev>
In-Reply-To: <607618@nixpkgs.nixlore.dev>
References: <607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607618#pullrequestreview-6514521892
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226124954.pJNXz-K5q66r5_4aaQqG90PGWK4IP5O4YAqzkb7S8Sk@z>

Changes requested.

Why not using `pyprojectVersionPatchHook` instead ? That's precisely why that hook was created.

It is also mentioned in the build log:

https://github.com/user-attachments/assets/861c7c05-893c-4e32-b1d5-8ca079b83a56
