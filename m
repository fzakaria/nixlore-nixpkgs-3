From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fails to build on darwin
Date: Tue, 31 May 2016 20:56:13 +0000
Message-ID: <15881.c222817795@nixpkgs.nixlore.dev>
In-Reply-To: <15881@nixpkgs.nixlore.dev>
References: <15881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15881#issuecomment-222817795
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, thanks! @ttuegel, have any ideas why that would've changed something? The issue appears to be that your rpath change caused one of our builds to hold onto more of the bootstrap tools than we wanted it to.
