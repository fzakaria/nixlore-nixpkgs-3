From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extension-ms-python-python: Init at 0.8.0
Date: Mon, 27 Nov 2017 01:44:30 +0000
Message-ID: <31221.c347058084@nixpkgs.nixlore.dev>
In-Reply-To: <31221@nixpkgs.nixlore.dev>
References: <31221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31221#issuecomment-347058084
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 you're right. It seems microsoft just forked the publisher's repository and changed the publisher to `ms-python`. On they original repository, there is a mention of the transfer of maintainer.

it gives us the following:

<https://ms-python.gallery.vsassets.io/_apis/public/gallery/publisher/ms-python/extension/python/0.7.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage>

but it seems there is a new version which I should upgrade us to

<https://ms-python.gallery.vsassets.io/_apis/public/gallery/publisher/ms-python/extension/python/0.8.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage>

will ping you when done.
