From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: 0.23 -> 0.23.1
Date: Sat, 23 May 2020 02:32:45 +0000
Message-ID: <88527.c632972683@nixpkgs.nixlore.dev>
In-Reply-To: <88527@nixpkgs.nixlore.dev>
References: <88527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88527#issuecomment-632972683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog looks okay: https://github.com/mchehab/zbar/blob/0.23.1/ChangeLog#L1-L15

We disable python and explicitly set gtk3 so the autodetect changes should not affect us.
