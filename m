From: "robintown" <robintown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor sporadically starts drifting on Lenovo T460 (Nub / Trackpoint issue)
Date: Sun, 11 Apr 2021 21:16:44 +0000
Message-ID: <54453.c817374029@nixpkgs.nixlore.dev>
In-Reply-To: <54453@nixpkgs.nixlore.dev>
References: <54453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54453#issuecomment-817374029
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am fairly certain that trackpoint drift is normal and inherent to how the pressure sensors calibrate themselves, not a software issue (certainly not specific to NixOS).

From [Reddit](https://www.reddit.com/r/thinkpad/comments/d75t7t/experiencing_trackpoint_drifting_problems/):

> The track point does constantly measure the force applied to it and if it is constant for a certain period the calibration is set to this force. But that means if you apply a constant force in one direction for a longer period, this is now the new normal and if you let go the curser moves in the opposite direction because now the force from your finger is gone. This is reset again after the same amount of time once no force is applied, which then stops the cursor.
