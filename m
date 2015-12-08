From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Tue, 08 Dec 2015 18:40:12 +0000
Message-ID: <11557.c162975079@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-162975079
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c used your script, thanks for pointing it out! Maybe we should make it more discoverable ...
@jagajaga Which rule are you referring to? "Format the commit in a following way:"? That doesn't seem apply according to the pattern since this is neither a pkg nor a service.

@dezgeg @jagajaga Please be aware of https://github.com/eduarrrd/nixpkgs/commit/6849fc2135a89b28518e269bb29f9bbd0c4f1962#commitcomment-14853912 , specifically: "For those who don’t see a benefit of this over keeping things just looking into Git data, remember that .git is not packaged when you download a source tarball, so you lose all that precious data."
