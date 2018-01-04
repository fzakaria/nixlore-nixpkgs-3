From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build vagrant from source
Date: Thu, 04 Jan 2018 08:25:01 +0000
Message-ID: <30952.c355224279@nixpkgs.nixlore.dev>
In-Reply-To: <30952@nixpkgs.nixlore.dev>
References: <30952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30952#issuecomment-355224279
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing @ryanartecona @zzamboni!
I've rebased this on the a freshly-rebased #33014, and added a patch to not show the unofficial installation warning. See the commit message for details on why that is better than setting the `VAGRANT_INSTALLER_ENV` variable.
