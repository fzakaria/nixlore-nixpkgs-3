From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 13:45:23 +0000
Message-ID: <21150.c267596984@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267596984
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, we're not done yet. E.g. there is no mechanism to provide SSSD's own configuration. Crucial PAM bits are missing. @dezgeg provided some bits that are missing in my implementation as well, like `authorized_keys_command`.   
Since I don't have an IPA instance to test all of SSSD with at home, I'll create one in AWS.  
Please bear with me, @abbradar.

@dezgeg, do you also need SSSD for IPA, or just as-is?
