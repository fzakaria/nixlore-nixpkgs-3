From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Sat, 03 Oct 2015 12:41:18 +0000
Message-ID: <9903.c145245607@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-145245607
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yes, I tried `videoDrivers = [ "ati" "nouveau" ];` and it worked, though I can see how the screen is build up when switching tags in i3. For example when switching to a full-screen-terminal tag, I can see how to lines are re-printed... not so nice, but at least I'm not using the proprietary things anymore.
