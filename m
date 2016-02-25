From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eclipse-plugins-cup: fix plugin file names
Date: Thu, 25 Feb 2016 21:13:33 +0000
Message-ID: <13164.c188991323@nixpkgs.nixlore.dev>
In-Reply-To: <13164@nixpkgs.nixlore.dev>
References: <13164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13164#issuecomment-188991323
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added an explicit dependency on the `zest` eclipse plugin (which is mentioned as a requirement on `feature.xml`), after including the corresponding package. Otherwise the user has to install the `zest` plugin manually.
