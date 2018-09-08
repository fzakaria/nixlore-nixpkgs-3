From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: fix build
Date: Sat, 08 Sep 2018 07:47:21 +0000
Message-ID: <46354.c419621070@nixpkgs.nixlore.dev>
In-Reply-To: <46354@nixpkgs.nixlore.dev>
References: <46354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46354#issuecomment-419621070
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tomboy` uses `mono46` and depends on `mono-addins` and `gtk-sharp_2_0`. So there was a mix of mono versions before this PR...
