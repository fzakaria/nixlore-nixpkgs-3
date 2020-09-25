From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade digikam: 6.2.0 -> 6.4.0
Date: Fri, 25 Sep 2020 08:16:50 +0000
Message-ID: <77581.c698792830@nixpkgs.nixlore.dev>
In-Reply-To: <77581@nixpkgs.nixlore.dev>
References: <77581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77581#issuecomment-698792830
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this issue; master has 6.4.0 as of commit 347ef4f7689566aa7b8d4c097d0e75029d5ce98a, so the title is misleading.

Pull request to upgrade from 6.4.0 to 7.1.0 is at https://github.com/NixOS/nixpkgs/pull/98721

Note that video playback is currently broken due to 5194e7c0cbb4601df1a57531bf5955c35bbf4314, which I intend to address after 7.1.0 gets merged.
