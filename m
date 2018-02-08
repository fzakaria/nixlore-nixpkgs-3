From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Thu, 08 Feb 2018 11:56:43 +0000
Message-ID: <33146.c364090162@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-364090162
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel could it be that you already have `QT_QPA_PLATFORM_PLUGIN_PATH` defined in your environment somehow, and that's why it's working for you? If so, is it a good idea to have that environment variable defined with the same value for all QT applications, rather than defining it per package? I would guess no…
