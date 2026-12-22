From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i18n.defaultLocale is not respected in many programs
Date: Tue, 22 Dec 2026 13:21:13 +0000
Message-ID: <46569.c7952489487@nixpkgs.nixlore.dev>
In-Reply-To: <46569@nixpkgs.nixlore.dev>
References: <46569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46569#issuecomment-7952489487
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant. I noticed that changing `i18n.defaultLocale` had no impact in KDE Plasma whatsoever. The wiki suggests a workaround for those that want to change the language from the UI, however I wanted to keep my system declarative.
