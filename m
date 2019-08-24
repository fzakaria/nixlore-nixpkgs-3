From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 21:43:25 +0000
Message-ID: <67357.c524582918@nixpkgs.nixlore.dev>
In-Reply-To: <67357@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#issuecomment-524582918
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made the latest change and it now uses the nixpkgs serialdv and cm256cc
So it should be fine for merging now (note that it might need to be modified to add hardware support (such as hackrf or rtl-sdr later on ))  :)
