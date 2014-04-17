From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission-gtk fail
Date: Thu, 17 Apr 2014 21:16:40 +0000
Message-ID: <2295.c40763913@nixpkgs.nixlore.dev>
In-Reply-To: <2295@nixpkgs.nixlore.dev>
References: <2295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2295#issuecomment-40763913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: file open/save dialogs from gtk3 need the gschemas from gtk3. That's the most common issue (it crashes when you try to display the dialog).
