From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd not starting
Date: Sun, 12 Nov 2017 11:13:59 +0000
Message-ID: <31485.c343729661@nixpkgs.nixlore.dev>
In-Reply-To: <31485@nixpkgs.nixlore.dev>
References: <31485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31485#issuecomment-343729661
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there was a few revisions of NixOS where services.locate created wrong permissions in some directory under /var. Perhaps if mlocate was selected. (Don't remember.)
