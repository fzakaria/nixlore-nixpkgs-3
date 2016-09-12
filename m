From: "kupiqu" <kupiqu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Konqueror starts with http://text/html
Date: Mon, 12 Sep 2016 15:28:35 +0000
Message-ID: <16601.c246385632@nixpkgs.nixlore.dev>
In-Reply-To: <16601@nixpkgs.nixlore.dev>
References: <16601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16601#issuecomment-246385632
X-GitHub-Login: kupiqu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem of konqueror.desktop. You can try copying the one in your system to $HOME/.local/share/applications/ and replacing Exec line to: 
`Exec=konqueror`
