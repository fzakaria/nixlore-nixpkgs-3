From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update mutt to 1.6.2
Date: Fri, 08 Jul 2016 18:38:19 +0000
Message-ID: <16772.c231439403@nixpkgs.nixlore.dev>
In-Reply-To: <16772@nixpkgs.nixlore.dev>
References: <16772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16772#issuecomment-231439403
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer  It [seems](http://www.neomutt.org/manual/optionalfeatures.html) we can simply enable and disable individual patches during configuration (I have not tried whether different patches have interdependencies). Perhaps we can allow that as configuration options for neomutt? Right now, we are just carrying all the patches in mutt without the ability to choose which ones to apply (unless one edits the nix file).
