From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: building does not find qt5
Date: Fri, 23 Sep 2016 10:30:55 +0000
Message-ID: <18796.c249157511@nixpkgs.nixlore.dev>
In-Reply-To: <18796@nixpkgs.nixlore.dev>
References: <18796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18796#issuecomment-249157511
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to find QT5 at build time, the dependency `qt5.qtbase.dev` is needed instead of `qt5.qtbase`, because it looks for some binary tools like `moc`, `rcc` and `uic`.
