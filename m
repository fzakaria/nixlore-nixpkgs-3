From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: update to version 2.6.3
Date: Sat, 02 Nov 2013 11:00:14 +0000
Message-ID: <1155.c27619729@nixpkgs.nixlore.dev>
In-Reply-To: <1155@nixpkgs.nixlore.dev>
References: <1155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1155#issuecomment-27619729
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: nixos takes care of adding gst_plugins_\* to a global GST_PLUGIN_PATH environment variable. this way you can choose, which plugins are available by just adding them to your environment.
