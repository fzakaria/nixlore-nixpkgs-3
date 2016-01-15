From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] budgie-desktop: init at 10.2.2
Date: Fri, 15 Jan 2016 10:06:22 +0000
Message-ID: <12150.c171920298@nixpkgs.nixlore.dev>
In-Reply-To: <12150@nixpkgs.nixlore.dev>
References: <12150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12150#issuecomment-171920298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this problem with `deepClone` that the hash changes. It doesn't match already.
