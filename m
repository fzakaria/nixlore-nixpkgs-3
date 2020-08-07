From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libayatana-appindicator: init at 0.5.4 libayatana-indicator: init at 0.6.3 ayatana-ido: init at 0.4.90
Date: Fri, 07 Aug 2020 19:58:06 +0000
Message-ID: <88783.c670688390@nixpkgs.nixlore.dev>
In-Reply-To: <88783@nixpkgs.nixlore.dev>
References: <88783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88783#issuecomment-670688390
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h Let's get those in a separate PR. It's more useful to match the interface as this PR does for a smooth migration, even if that means miming dubious things, and then clean up both interfaces after.

We could commute the steps too: clean up the old library's interface, and then add the new library matching the now--improved interface. That's not necessary better or worse---the important thing being the smooth transition. But given that this PR already exists, I'd say that tips the scales so it's land this then cleanup.
