From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxmaxima missing hicolor icon theme?
Date: Tue, 14 Nov 2017 11:31:02 +0000
Message-ID: <18479.c344230724@nixpkgs.nixlore.dev>
In-Reply-To: <18479@nixpkgs.nixlore.dev>
References: <18479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18479#issuecomment-344230724
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 it is not that easy as the user choose there gtk theme. We can only point `GTK_DATA_PREFIX` to one profile at the time in example user profile or the system profile. We can however provide default icons, what I did for wxmaxima now.
