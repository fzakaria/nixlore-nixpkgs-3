From: "jim-ww" <jim-ww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Sat, 19 Dec 2026 12:22:58 +0000
Message-ID: <554077.c7866970352@nixpkgs.nixlore.dev>
In-Reply-To: <554077@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#issuecomment-7866970352
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219122258.LltJJuZprw-1E8mP5nCS_pWuP_sM5TeGpjtlfJzFgEE@z>

> There are many small details that could make future maintenance more difficult. The most serious issue, of course, is that you have disabled the checks. You should generally never do this—certainly not without a very good reason, and even then, only with great reluctance. Unless these are enabled, it is highly unlikely that your submission will be approved. Furthermore, several other fundamental elements are missing:
> 
>     * A changelog.
> 
>     * A `versionCheckHook` — if you don’t have a CLI, you could try to construct one using `versionCheckArgs`. However, the cleanest approach in this case would be to include a clear comment explaining why this isn’t possible.

@Guelakais thanks for the comprehensive review, applied all of it
