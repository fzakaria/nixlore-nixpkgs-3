From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update the VA-API patch (fix #81909)
Date: Tue, 10 Mar 2020 10:26:57 +0000
Message-ID: <81975.c597012485@nixpkgs.nixlore.dev>
In-Reply-To: <81975@nixpkgs.nixlore.dev>
References: <81975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81975#issuecomment-597012485
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked on my test setup (`Video Decode: Enabled` and `MojoVideoDecoder`).

**Update**: I've also backported the fix to 19.09 and 20.03.
