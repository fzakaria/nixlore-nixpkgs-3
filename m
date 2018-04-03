From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Tue, 03 Apr 2018 07:06:13 +0000
Message-ID: <38024.c378149776@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-378149776
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that data files generated are meant to be able to be updated: https://github.com/openvenues/libpostal#data-files

Does that mean the build expression needs to put these files in a temporary location? How would one do this? Do we always expect that there's a mutable home directory with relevant data files? Or do we just fix them just like the built source code?
