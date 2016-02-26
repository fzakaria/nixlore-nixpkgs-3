From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Fri, 26 Feb 2016 15:28:19 +0000
Message-ID: <13452.c189322733@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-189322733
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have probably underestimated severity because I used LibreOffice just fine after the update (and I am currently trying to build a fix without splitting LibreOffice into many-staged build). 

OK, pushed the temporary revert, hopefully it works
