From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testdisk/photorec packaged twice
Date: Sun, 08 Sep 2019 18:01:36 +0000
Message-ID: <67953.c529227472@nixpkgs.nixlore.dev>
In-Reply-To: <67953@nixpkgs.nixlore.dev>
References: <67953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67953#issuecomment-529227472
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz: my two cents: I'm not sure it's worth pointing the "less desirable" one (which-ever that is) and maybe instead throw a deprecation warning on that one pointing to the correct one, which could convince people to migrate away quicker, so the old attribute could be ditched sooner. 

I am not aware if there is any proper deprecation process, but for the packages in question, which are not likely to be super-core components, a more lightweight approach could be just fine. 

Are you planning to tackle this, or should I give it a shot?
